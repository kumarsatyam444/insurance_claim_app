# Deployment Guide

This guide covers deploying the Insurance Claim Management System to production.

## Prerequisites

- Flutter SDK installed and up to date
- Git repository initialized
- Access to hosting platform of choice

## Building for Web

### Release Build
```bash
flutter build web --release
```

This creates an optimized production build in `build/web/`.

### Build Output Structure
```
build/web/
├── index.html
├── main.dart.js
├── flutter.js
├── assets/
├── icons/
└── manifest.json
```

## Deployment Platforms

### 1. Firebase Hosting (Recommended)

**Setup:**
```bash
npm install -g firebase-tools
firebase login
firebase init hosting
```

**Configure `firebase.json`:**
```json
{
  "hosting": {
    "public": "build/web",
    "ignore": ["firebase.json", "**/.*", "**/node_modules/**"],
    "rewrites": [
      {
        "source": "**",
        "destination": "/index.html"
      }
    ]
  }
}
```

**Deploy:**
```bash
flutter build web --release
firebase deploy --only hosting
```

**URL:** `https://your-project.firebaseapp.com`

### 2. Netlify

**Method A: CLI**
```bash
npm install -g netlify-cli
flutter build web --release
netlify deploy --prod --dir build/web
```

**Method B: Drag & Drop**
1. Go to [netlify.com](https://netlify.com)
2. Sign up/login
3. Drag and drop `build/web` folder
4. Site goes live automatically

**Custom Domain:**
1. Add your domain in Netlify settings
2. Update DNS records

### 3. Vercel

```bash
npm install -g vercel
flutter build web --release
vercel --prod
```

### 4. GitHub Pages

**Setup:**
```bash
git checkout --orphan gh-pages
git rm -rf .
flutter build web --release
cp -r build/web/* .
git add .
git commit -m "Deploy web app"
git push origin gh-pages
```

**Enable in GitHub:**
1. Go to Settings → Pages
2. Select `gh-pages` branch
3. Save

**URL:** `https://username.github.io/repository-name`

### 5. Traditional Web Server (Nginx/Apache)

**Build:**
```bash
flutter build web --release
```

**Copy to Server:**
```bash
scp -r build/web/* user@server:/var/www/html/
```

**Nginx Configuration:**
```nginx
server {
    listen 80;
    server_name yourdomain.com;
    
    root /var/www/html;
    index index.html;
    
    location / {
        try_files $uri $uri/ /index.html;
    }
    
    # Cache busting for assets
    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg|woff|woff2)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }
    
    # Don't cache HTML
    location ~ \.html$ {
        expires -1;
        add_header Cache-Control "public, must-revalidate, proxy-revalidate";
    }
}
```

**Apache Configuration:**
```apache
<Directory /var/www/html>
    RewriteEngine On
    RewriteBase /
    RewriteRule ^index\.html$ - [L]
    RewriteCond %{REQUEST_FILENAME} !-f
    RewriteCond %{REQUEST_FILENAME} !-d
    RewriteRule . /index.html [L]
</Directory>
```

### 6. Docker Deployment

**Dockerfile:**
```dockerfile
FROM nginx:alpine

# Build Flutter app
FROM google/dart:latest as builder
WORKDIR /app
COPY . .
RUN apt-get update && apt-get install -y git wget
RUN git clone https://github.com/flutter/flutter.git /usr/local/flutter
ENV PATH="/usr/local/flutter/bin:${PATH}"
RUN flutter pub get
RUN flutter build web --release

# Serve with Nginx
FROM nginx:alpine
COPY --from=builder /app/build/web /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
```

**Build and Run:**
```bash
docker build -t insurance-claim-app .
docker run -p 80:80 insurance-claim-app
```

## Performance Optimization

### 1. Enable GZIP Compression
```nginx
gzip on;
gzip_types text/plain text/css application/javascript;
gzip_min_length 1000;
```

### 2. Set Cache Headers
```
# HTML: No cache
Cache-Control: public, must-revalidate

# JS/CSS: Cache for 1 year
Cache-Control: public, max-age=31536000, immutable

# Images: Cache for 30 days
Cache-Control: public, max-age=2592000
```

### 3. Minify & Optimize
```bash
flutter build web --release --split-debug-info
```

### 4. Use CDN
- Cloudflare
- AWS CloudFront
- Fastly
- Akamai

## SSL/HTTPS

All deployment platforms (Firebase, Netlify, Vercel, GitHub Pages) provide free HTTPS.

For self-hosted:
```bash
certbot certonly --standalone -d yourdomain.com
```

## Monitoring & Analytics

### Firebase Analytics
Add to `main.dart`:
```dart
import 'firebase_analytics/firebase_analytics.dart';

final analytics = FirebaseAnalytics.instance;
```

### Google Analytics
Add to `web/index.html`:
```html
<script async src="https://www.googletagmanager.com/gtag/js?id=GA_MEASUREMENT_ID"></script>
```

## Rollback Strategy

### Firebase
```bash
firebase hosting:rollback
```

### Git-based
```bash
git revert <commit-hash>
git push origin main
```

## Health Checks

After deployment, verify:

1. **Homepage loads:**
   ```bash
   curl -I https://yourdomain.com
   ```

2. **Claims can be created** - test in browser
3. **Bills can be added** - test in browser
4. **Status transitions work** - test in browser
5. **Responsive on mobile** - test on phone

## Scaling

If you need to handle many concurrent users:

1. **CDN**: Use Cloudflare or AWS CloudFront
2. **Caching**: Implement Redis for state
3. **Load Balancing**: Use AWS ALB or Nginx
4. **Database**: Add backend with persistent storage

## Troubleshooting

### Blank Page After Deployment
- Check browser console for errors
- Clear cache (Ctrl+Shift+Delete)
- Check routing configuration

### Assets Not Loading
- Verify `web/index.html` base href
- Check file permissions (755 for directories, 644 for files)
- Ensure gzip is working

### CORS Issues
Add headers for API calls:
```nginx
add_header Access-Control-Allow-Origin "*";
add_header Access-Control-Allow-Methods "GET, POST, OPTIONS";
```

## Maintenance

### Regular Updates
```bash
flutter upgrade
flutter pub upgrade
```

### Monitoring
- Monitor error logs
- Check uptime monitoring services
- Review user feedback

### Backups
Version control is your backup:
```bash
git remote add github https://github.com/username/repo.git
git push github main
```

## Security Checklist

- [ ] SSL/HTTPS enabled
- [ ] Security headers configured
- [ ] Input validation working
- [ ] No sensitive data in logs
- [ ] API endpoints secured (if added)
- [ ] CORS configured properly
- [ ] Rate limiting enabled (if available)

## Cost Estimation

| Platform | Free Tier | Typical Cost |
|----------|-----------|-------------|
| Firebase | 5GB/month storage | $0.18/GB |
| Netlify | 300 minutes/month builds | $19-49/month |
| Vercel | 100GB/month bandwidth | $20/month |
| GitHub Pages | 100GB/month | Free (public) |
| Traditional Server | N/A | $10-100/month |

---

For more help, see [README.md](README.md) and [QUICKSTART.md](QUICKSTART.md)

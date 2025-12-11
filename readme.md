# reCAPTCHA Null Token Issue - Test Project

A local testing environment for debugging reCAPTCHA v3 Enterprise token generation and validation issues with the enrollment API.

## Purpose

This project provides a minimal HTML page to test reCAPTCHA v3 Enterprise integration locally. It helps diagnose issues where reCAPTCHA tokens may be null or invalid when submitting enrollment requests to the member service API.

## Prerequisites

- Node.js and npm installed
- Chocolatey (for Windows) or OpenSSL installed
- `http-server` npm package (installed globally)

## Setup

### 1. Install OpenSSL (Windows)

If you don't have OpenSSL installed, use Chocolatey:

```bash
choco install openssl
```

### 2. Install http-server

```bash
npm install -g http-server
```

### 3. Generate SSL Certificate

reCAPTCHA requires HTTPS to work properly. Generate a self-signed certificate for local development:

```bash
openssl req -x509 -newkey rsa:2048 -keyout key.pem -out cert.pem -days 365 -nodes -subj "/CN=localhost"
```

This will create:
- `key.pem` - Private key file
- `cert.pem` - Certificate file

**Note:** Make sure these files are in the project root directory.

## Running the Test

### Option 1: Using the batch file

Simply double-click `run.bat` or run it from the command line:

```bash
run.bat
```

### Option 2: Manual command

```bash
http-server . -S -C cert.pem -K key.pem -p 8443
```

The server will start on `https://localhost:8443`

### 3. Access the Test Page

1. Open your browser and navigate to `https://localhost:8443`
2. Accept the browser security warning for the self-signed certificate
3. Click the "Submit" button to test reCAPTCHA token generation
4. Check the browser console and the result div for token and API response details

## Configuration

The test page is configured with:

- **reCAPTCHA Site Key**: `6Lf_4h8sAAAAACnHGRXiXDtEh4zDibND5-3ogsG3`
- **reCAPTCHA Action**: `j`
- **API Endpoint**: `https://api-stage.identityiq.com/member-service/v2/gateway/enroll`
- **Port**: `8443`

To modify these values, edit the constants in `index.html`:

```javascript
const siteKey = '6Lf_4h8sAAAAACnHGRXiXDtEh4zDibND5-3ogsG3'
const action = 'j'
const apiUrl = 'https://api-stage.identityiq.com/member-service/v2/gateway/enroll'
```

## What It Does

1. Loads reCAPTCHA Enterprise v3 script
2. On button click, executes reCAPTCHA and retrieves a token
3. Sends an enrollment request to the API with the token included in the payload
4. Displays the API response (success or error) on the page

## Troubleshooting

### Browser Security Warning

When accessing `https://localhost:8443`, your browser will show a security warning because the certificate is self-signed. This is expected for local development. Click "Advanced" and proceed to the site.

### Token is Null

If the reCAPTCHA token is null:
- Ensure you're accessing the page via HTTPS (not HTTP)
- Check that the reCAPTCHA site key is valid and configured for your domain
- Verify the domain is whitelisted in your reCAPTCHA Enterprise console
- Check browser console for any JavaScript errors

### Certificate Issues

If `http-server` can't find the certificate files:
- Ensure `cert.pem` and `key.pem` are in the project root directory
- Regenerate the certificates if needed using the OpenSSL command above

### Port Already in Use

If port 8443 is already in use, modify the port in `run.bat`:

```bash
http-server . -S -C cert.pem -K key.pem -p 8444
```

## Files

- `index.html` - Main test page with reCAPTCHA integration
- `run.bat` - Batch script to start the HTTPS server
- `cert.pem` - SSL certificate (generated, not in repo)
- `key.pem` - SSL private key (generated, not in repo)

## Notes

- This is a testing/diagnostic tool, not for production use
- The enrollment data in `index.html` contains test data - modify as needed for your tests
- The reCAPTCHA site key and API endpoint are configured for staging environment

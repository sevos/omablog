# Omablog

A minimal Rails 8 blog application built with Hotwire, Tailwind CSS, SQLite, and deployed with Kamal.

## Installation & Deployment

This project is designed to be deployed to your own VPS. Each user should maintain their own **private repository** containing secrets and deployment configuration.

**Note:** GitHub does not allow private forks of public repositories. Instead, you need to create a private copy by duplicating the repository.

### Setup Your Private Repository

1. **Create a new private repository** on GitHub (or your Git hosting service) - do NOT initialize it with any files

2. **Clone this repository as a bare repository:**
   ```bash
   git clone --bare https://github.com/original-repo/omablog.git
   cd omablog.git
   ```

3. **Mirror-push to your new private repository:**
   ```bash
   git push --mirror https://github.com/your-username/omablog-private.git
   cd ..
   rm -rf omablog.git
   ```

4. **Clone your private repository:**
   ```bash
   git clone https://github.com/your-username/omablog-private.git
   cd omablog-private
   ```

5. **Add the original repository as upstream remote:**
   ```bash
   git remote add upstream https://github.com/original-repo/omablog.git
   git remote set-url --push upstream DISABLE  # Prevent accidental pushes to upstream
   ```

6. **Create a `private` branch** for your deployment configuration:
   ```bash
   git checkout -b private
   ```

7. **Set up Rails credentials with new secrets:**

   Generate a new master key:
   ```bash
   openssl rand -hex 16 | tr -d '\n' > config/master.key
   ```

   Remove the existing credentials file and regenerate it:
   ```bash
   rm config/credentials.yml.enc
   EDITOR=nano bin/rails credentials:edit
   ```

   Save and exit the editor.

8. **Configure your deployment** by editing `config/deploy.yml`:

   You need to customize:

   - **Service name**: Change `service: omablog` to your preferred service name
   - **Server address**: Update the web server IP/hostname under `servers.web`
   - **Domain**: Set `proxy.host` to your actual domain name
   - **SSH user**: Set `ssh.user` to your server's SSH user (e.g., `ubuntu`)
   - **Storage volume**: Configure `volumes` with the path on your server for persistent storage

   Example configuration:
   ```yaml
   service: blog
   servers:
     web:
       - your-server.example.com
   proxy:
     ssl: true
     host: blog.example.com
   ssh:
     user: ubuntu
   volumes:
     - "/home/ubuntu/blog:/app/storage"
   ```

9. **Commit your private configuration** (note: `config/master.key` is gitignored, `.kamal/secrets` will read from it):
   ```bash
   git add config/deploy.yml config/credentials.yml.enc
   git commit -m "Add private deployment configuration and credentials"
   git push origin private
   ```

### Keeping Up to Date with Upstream

To merge upstream changes while maintaining your private configuration:

```bash
# Fetch latest changes from upstream
git fetch upstream

# Merge upstream changes into your master branch
git checkout master
git merge upstream/master
git push origin master

# Merge into your private branch and resolve conflicts
git checkout private
git merge master
git push origin private
```

### Deploy to Your VPS

Once your configuration is complete on the `private` branch:

```bash
bundle install
bundle exec kamal setup  # First time only
bundle exec kamal deploy # Subsequent deployments
```

For more deployment commands, see the [Kamal documentation](https://kamal-deploy.org).

## License

This project is licensed under the MIT License - see the [LICENSE.md](LICENSE.md) file for details.

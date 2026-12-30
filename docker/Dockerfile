# Development environment for the Volumio UI (old toolchain: Node 10, Bower, gulp 3)
FROM node:10.22.1-buster
WORKDIR /app
# GitHub no longer serves git:// URLs, which bower.json still uses
RUN git config --global url."https://".insteadOf git://
RUN npm install -g bower@1.8.8
COPY package.json ./
RUN npm install --unsafe-perm
COPY bower.json .bowerrc ./
RUN bower install --allow-root --config.interactive=false
COPY . .
COPY docker/start.sh /usr/local/bin/start-ui
EXPOSE 3000 3001
CMD ["sh", "/usr/local/bin/start-ui"]

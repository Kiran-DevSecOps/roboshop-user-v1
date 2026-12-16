FROM        node:20
RUN         useradd -d /app roboshop
RUN         mkdir /app && chown roboshop:roboshop /app
USER        roboshop
WORKDIR     /app
COPY        --chown=roboshop:roboshop package.json server.js /app/
RUN         npm install
ENTRYPOINT  ["node", "/app/server.js"]
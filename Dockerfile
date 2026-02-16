# This is a comment

# Use a lightweight debian os
# as the base image
FROM debian:stable-slim

# execute the 'echo "hello world"'
# command when the container runs
## ----- uncomment below ----------
#CMD ["echo", "hello world"]

ENV PORT=8991

# COPY source destination
COPY dock /bin/dock

#automatically starts the server process in the container
CMD ["/bin/dock"]

#build
#RUN THIS INI TERMINAL
#docker build . -t dock:latest

#run
#RUN THIS INI TERMINAL
#docker run -p 8010:8010 dock
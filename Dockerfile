FROM alpine:latest

LABEL maintainer="Pradyumna Paranjape <pradyparanjpe@rediffmail.com>"

RUN apk add --no-cache ca-certificates emacs-nox

WORKDIR /root

COPY init.el /root/.emacs.d/
COPY entrypoint.sh /

ENTRYPOINT [ "/entrypoint.sh" ]
CMD [ "emacs" ]

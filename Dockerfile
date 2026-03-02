# syntax=docker/dockerfile:1.7

FROM nginx:alpine AS base
COPY docker/nginx/default.conf /etc/nginx/conf.d/default.conf

FROM base AS prod
COPY mandelbox.html /usr/share/nginx/html/mandelbox.html

FROM base AS dev
# Dev compose bind-mounts mandelbox.html for immediate local edits.
COPY mandelbox.html /usr/share/nginx/html/mandelbox.html

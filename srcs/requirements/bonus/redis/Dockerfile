FROM alpine:3.19

# Upgrades packages & installs Redis & its dependencies
RUN apk update && apk add --no-cache redis

# Exposes default Redis port
EXPOSE 6379

# Command to run Redis in server mode
CMD ["redis-server", "--bind", "0.0.0.0", "--protected-mode", "no"]
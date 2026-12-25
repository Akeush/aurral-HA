# Official upstream image; keep the tag equal to "version" in config.yaml.
FROM ghcr.io/lklynet/aurral:3.5.2

ARG BUILD_VERSION
ARG BUILD_ARCH
LABEL \
  io.hass.version="${BUILD_VERSION}" \
  io.hass.type="app" \
  io.hass.arch="${BUILD_ARCH}"

COPY --chmod=755 run.sh /usr/local/bin/ha-run.sh

# Setting ENTRYPOINT clears the inherited CMD, so both are declared.
ENTRYPOINT ["tini", "-s", "--", "ha-run.sh"]
CMD ["node", "--max-semi-space-size=4", "--optimize-for-size", "backend/dist/server.mjs"]

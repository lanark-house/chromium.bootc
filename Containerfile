# Fedora IoT bootc base image with Chromium.
# A base for bootc host images that need a browser: the Chromium layer
# is committed here, on the GitHub arm64 runners, because it exceeds
# the memory available to the GitLab kata job guests.
FROM quay.io/fedora/fedora-iot:45

# Weak dependencies stay off: their packages (desktop portals, pipewire,
# geoclue) are not used by a kiosk and only add layer size.
RUN dnf -y --setopt=install_weak_deps=False install \
      chromium \
    && dnf clean all

# Ensure the chromium-browser link exists
RUN if [ ! -f /usr/bin/chromium-browser ] && [ -f /usr/bin/chromium ]; then \
      ln -s /usr/bin/chromium /usr/bin/chromium-browser; \
    fi

RUN bootc container lint

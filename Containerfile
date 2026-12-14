# CentOS Stream 9 bootc base image with Chromium.
# Consumed as the base image for bootc host images that need a browser
# (lanark.house/dashboards builds FROM this image). The Chromium layer
# is committed here, on the GitHub arm64 runners, because it exceeds the
# memory available to the GitLab kata job guests.
FROM quay.io/centos-bootc/centos-bootc:stream9

# Weak dependencies stay off: their packages (desktop portals, pipewire,
# geoclue) are not used by a kiosk and only add layer size.
RUN dnf -y install epel-release && \
    dnf -y --setopt=install_weak_deps=False install \
      chromium \
    && dnf clean all

# Ensure the chromium-browser link exists
RUN if [ ! -f /usr/bin/chromium-browser ] && [ -f /usr/bin/chromium ]; then \
      ln -s /usr/bin/chromium /usr/bin/chromium-browser; \
    fi

RUN bootc container lint

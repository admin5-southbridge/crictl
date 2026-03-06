FROM alpine:3.20

ARG CRICTL_VERSION=v1.30.1

RUN apk add --no-cache curl tar ca-certificates \
 && curl -L https://github.com/kubernetes-sigs/cri-tools/releases/download/${CRICTL_VERSION}/crictl-${CRICTL_VERSION}-linux-amd64.tar.gz \
    -o /tmp/crictl.tar.gz \
 && tar -C /usr/local/bin -xzf /tmp/crictl.tar.gz \
 && chmod +x /usr/local/bin/crictl \
 && rm -f /tmp/crictl.tar.gz

RUN mkdir -p /etc

RUN printf "runtime-endpoint: unix:///run/containerd/containerd.sock\n\
image-endpoint: unix:///run/containerd/containerd.sock\n\
timeout: 10\n" > /etc/crictl.yaml

ENTRYPOINT ["crictl"]
CMD ["--help"]

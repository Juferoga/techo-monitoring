FROM hashicorp/terraform:1.17.2 AS test
WORKDIR /workspace
COPY . .
RUN terraform fmt -check -diff -recursive && \
    terraform init -backend=false -input=false && \
    terraform validate

FROM hashicorp/terraform:1.17.2 AS runtime
RUN addgroup -S techo && adduser -S -G techo techo
WORKDIR /workspace
COPY --chown=techo:techo . .
USER techo
CMD ["version"]

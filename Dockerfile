FROM denoland/deno:2.1.4 AS runner
WORKDIR /app
COPY deno.json main.ts ./
RUN deno cache main.ts
EXPOSE 8080
USER deno
CMD ["deno", "run", "--allow-net", "--allow-env", "main.ts"]
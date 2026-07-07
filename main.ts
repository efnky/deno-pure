const port = Number(Deno.env.get("PORT") ?? 8000);

Deno.serve({ port }, () => new Response(`deno-pure up on :${port}\n`));

console.log(`Listening on :${port}`);

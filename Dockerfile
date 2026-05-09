FROM node:22-slim
WORKDIR /app
RUN echo '{"name":"hello","version":"1.0.0","type":"module"}' > package.json
RUN echo 'import http from "node:http"; const port = Number(process.env.PORT||3000); http.createServer((_,res)=>{res.writeHead(200);res.end("hello from webapp containers\n")}).listen(port,"0.0.0.0",()=>console.log("listening",port))' > index.js
ENV PORT=3000
EXPOSE 3000
CMD ["node","index.js"]

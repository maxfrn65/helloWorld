# Commandes Docker

### Build de l'image
```
docker build -t helloworld .
```

### Exécution du conteneur
```
docker run -d --name helloworld -p 8082:8080 helloworld
```

### Taggage de l'image
```
docker tag helloworld maxfrn65/helloworld:1.0
```

### Push de l'image vers Docker Hub
```
docker push maxfrn65/helloworld:1.0
```

URL de l'image Docker Hub : https://hub.docker.com/repository/docker/maxfrn65/helloworld/general

### Command start hugo 124 with sharing source code

```sh
docker run -ti --rm --name hugo-install -p 1313:1313 -p 2222:22 -v  ~/Data/cloud/01-first-cloud-journey/01-blog:/src hugo /bin/bash
```


```sh
hugo server --bind=172.17.0.2 --baseURL=http://172.17.0.2 --port=1313
```
sudo vim web/index.html
sudo docker build -t web2-rodriguez .
sudo docker login
sudo docker tag web2-rodriguez valentinorodriguez/web2-rodriguez
sudo docker push valentinorodriguez/web2-rodriguez
sudo vim docker-compose.yml
sudo vim web/file/info.txt
sudo docker compose up -d


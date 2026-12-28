useradd -m builder
passwd -d builder
tar -cf - ./ytproxy-go | su - builder -c "tar -C /home/builder -xf -"
su - builder -c "PATH=$PATH; cd ytproxy-go && make build"
mkdir -p ./out
tar -C /home/builder/ytproxy-go -cf - ytproxy-go | gzip -n > ./out/ytproxy-go-$(uname -m).tar.gz

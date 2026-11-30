FROM ${BUSYBOX_IMAGE:-busybox:1}
EXPOSE 8080
CMD ["find","/data","!","(","-user","1000","-group","1000",")","-exec","chown","-h","1000:1000","{}","+"]

FROM busybox:1.37
EXPOSE 8080
CMD ["sh","-c","mkdir -p /music/sample && [ -f /music/sample/song1.mp3 ] || wget -q -O /music/sample/song1.mp3 https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3; ls -la /music/sample"]

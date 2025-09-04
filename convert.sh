for i in *.avi;
  do name=`echo "$i" | rev | cut -c 5- | rev`
  echo "$name"
  ffmpeg -i "$i" -acodec aac -ac 1 -ab 64k -vcodec libx264 -profile:v high -preset slow -vb 550k "${name}.mp4"
  rm "${name}.avi"
done

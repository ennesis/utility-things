echo running script in "$PWD"
for i in ./to-remux/*.mp4; do
  # Extract the filename without the extension
  subname="${i%.mp4}"
  filename=${subname:11}
  ffmpeg -i "$i" -map 0:v -map 0:a -acodec pcm_s16le -vcodec copy -threads 6 "./remuxed/${filename}-remuxed.mp4"
done
for i in ./to-remux/*.mov; do
  # Extract the filename without the extension
  subname="${i%.mov}"
  filename=${subname:11}
  ffmpeg -i "$i" -map 0:v -map 0:a -acodec pcm_s16le -vcodec copy -threads 6 "./remuxed/${filename}-remuxed.mov"
done
for i in ./to-remux/*.mkv; do
  # Extract the filename without the extension
  subname="${i%.mkv}"
  filename=${subname:11}
  ffmpeg -i "$i" -map 0:v -map 0:a -acodec pcm_s16le -vcodec copy -threads 6 "./remuxed/${filename}-remuxed.mkv"
done
echo done

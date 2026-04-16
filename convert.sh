mkdir ../meshes_glb
for f in ./*.STL; do
	out="../meshes_glb/${f%.STL}.glb"
	conda run -n pythonocc python /opt/3d-model-convert-to-gltf/server/convert.py stl "$f" "$out"
done

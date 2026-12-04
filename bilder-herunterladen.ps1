# Laedt alle Bilder der bisherigen Wix-Seite in den Ordner "images".
# Ausfuehren in PowerShell im Website-Ordner:  powershell -ExecutionPolicy Bypass -File bilder-herunterladen.ps1
New-Item -ItemType Directory -Force -Path "images" | Out-Null
$bilder = @{
  "hero" = "https://static.wixstatic.com/media/99fa17_ade6467feee644be82d3aea79e20d6f8~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "portrait" = "https://static.wixstatic.com/media/99fa17_d37fe45eca8e48bdb6d40cd8751174d6~mv2.jpeg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "werkstatt-1" = "https://static.wixstatic.com/media/99fa17_baa994c8161a4dbdacb7e93e3feb364f~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "werkstatt-2" = "https://static.wixstatic.com/media/99fa17_5fee8d81ccf44c25bba2138fb8dc5589~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "ueber-mich" = "https://static.wixstatic.com/media/99fa17_0ad398e54c8f41719d1df20bd7c57088~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "kontakt" = "https://static.wixstatic.com/media/99fa17_8479467dd34547aa8431da098cd4f5a7~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-01" = "https://static.wixstatic.com/media/99fa17_4d796b1777504beb85601ccd9d8ccdf4~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-02" = "https://static.wixstatic.com/media/99fa17_48f02c30d56d40629bcb09c5a6046a54~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-03" = "https://static.wixstatic.com/media/99fa17_2f6bea6c8ceb4d99b8be97d4f55cbb25~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-04" = "https://static.wixstatic.com/media/99fa17_ed7f07e56c6046f8a7eefe403b1f39b1~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-05" = "https://static.wixstatic.com/media/99fa17_0c8e5f3722b24416b71b24b3c867ef31~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-06" = "https://static.wixstatic.com/media/99fa17_533492dfac664333aa758191c9e6ac22~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-07" = "https://static.wixstatic.com/media/99fa17_b895ccf8987440f68ba5d91d80181a04~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-08" = "https://static.wixstatic.com/media/99fa17_4cddcec3081947c0ae4f7f5284a68348~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-09" = "https://static.wixstatic.com/media/99fa17_38ffa41f9aa14ebebea3d0abf3f80004~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-10" = "https://static.wixstatic.com/media/99fa17_80f035c96cdb48abb2619a5c3ea841e0~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-11" = "https://static.wixstatic.com/media/99fa17_3d86bfc3d29f4895be30bdff18f58ffc~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-12" = "https://static.wixstatic.com/media/99fa17_ff029844675d4be79d504906c120d733~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-13" = "https://static.wixstatic.com/media/99fa17_2e40af1e0f4445ce8b8df365999d4e01~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-14" = "https://static.wixstatic.com/media/99fa17_dfafa7c484f048498e2d056953ba05aa~mv2.jpeg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-15" = "https://static.wixstatic.com/media/99fa17_e1411c47e1da4dfa985f21efc02b5dfe~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-16" = "https://static.wixstatic.com/media/99fa17_5442a031d3314de3a7196628f8eae661~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-17" = "https://static.wixstatic.com/media/99fa17_5843682269fa4b6693745cfae5cb67eb~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-18" = "https://static.wixstatic.com/media/99fa17_8a5c6544161a4bf1a9062b950a430af1~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-19" = "https://static.wixstatic.com/media/99fa17_83df2f5ac6a749d787678cdeb3b2259f~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
  "schmuck-20" = "https://static.wixstatic.com/media/99fa17_b5a048804a1540eaa73ce5ca2bd08053~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
}
foreach ($name in $bilder.Keys) {
  Write-Host "Lade $name.jpg ..."
  Invoke-WebRequest -Uri $bilder[$name] -OutFile "images/$name.jpg"
  "schmuck-20" = "https://static.wixstatic.com/media/99fa17_b5a048804a1540eaa73ce5ca2bd08053~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg"
}
Write-Host "Fertig."

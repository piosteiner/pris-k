#!/usr/bin/env bash
# Laedt alle Bilder der bisherigen Wix-Seite in den Ordner "images". Ausfuehren im Website-Ordner: bash bilder-herunterladen.sh
set -e; mkdir -p images
curl -fsSL -o images/hero.jpg "https://static.wixstatic.com/media/99fa17_ade6467feee644be82d3aea79e20d6f8~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo hero.jpg
curl -fsSL -o images/portrait.jpg "https://static.wixstatic.com/media/99fa17_d37fe45eca8e48bdb6d40cd8751174d6~mv2.jpeg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo portrait.jpg
curl -fsSL -o images/werkstatt-1.jpg "https://static.wixstatic.com/media/99fa17_baa994c8161a4dbdacb7e93e3feb364f~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo werkstatt-1.jpg
curl -fsSL -o images/werkstatt-2.jpg "https://static.wixstatic.com/media/99fa17_5fee8d81ccf44c25bba2138fb8dc5589~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo werkstatt-2.jpg
curl -fsSL -o images/ueber-mich.jpg "https://static.wixstatic.com/media/99fa17_0ad398e54c8f41719d1df20bd7c57088~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo ueber-mich.jpg
curl -fsSL -o images/kontakt.jpg "https://static.wixstatic.com/media/99fa17_8479467dd34547aa8431da098cd4f5a7~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo kontakt.jpg
curl -fsSL -o images/schmuck-01.jpg "https://static.wixstatic.com/media/99fa17_4d796b1777504beb85601ccd9d8ccdf4~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-01.jpg
curl -fsSL -o images/schmuck-02.jpg "https://static.wixstatic.com/media/99fa17_48f02c30d56d40629bcb09c5a6046a54~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-02.jpg
curl -fsSL -o images/schmuck-03.jpg "https://static.wixstatic.com/media/99fa17_2f6bea6c8ceb4d99b8be97d4f55cbb25~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-03.jpg
curl -fsSL -o images/schmuck-04.jpg "https://static.wixstatic.com/media/99fa17_ed7f07e56c6046f8a7eefe403b1f39b1~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-04.jpg
curl -fsSL -o images/schmuck-05.jpg "https://static.wixstatic.com/media/99fa17_0c8e5f3722b24416b71b24b3c867ef31~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-05.jpg
curl -fsSL -o images/schmuck-06.jpg "https://static.wixstatic.com/media/99fa17_533492dfac664333aa758191c9e6ac22~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-06.jpg
curl -fsSL -o images/schmuck-07.jpg "https://static.wixstatic.com/media/99fa17_b895ccf8987440f68ba5d91d80181a04~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-07.jpg
curl -fsSL -o images/schmuck-08.jpg "https://static.wixstatic.com/media/99fa17_4cddcec3081947c0ae4f7f5284a68348~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-08.jpg
curl -fsSL -o images/schmuck-09.jpg "https://static.wixstatic.com/media/99fa17_38ffa41f9aa14ebebea3d0abf3f80004~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-09.jpg
curl -fsSL -o images/schmuck-10.jpg "https://static.wixstatic.com/media/99fa17_80f035c96cdb48abb2619a5c3ea841e0~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-10.jpg
curl -fsSL -o images/schmuck-11.jpg "https://static.wixstatic.com/media/99fa17_3d86bfc3d29f4895be30bdff18f58ffc~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-11.jpg
curl -fsSL -o images/schmuck-12.jpg "https://static.wixstatic.com/media/99fa17_ff029844675d4be79d504906c120d733~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-12.jpg
curl -fsSL -o images/schmuck-13.jpg "https://static.wixstatic.com/media/99fa17_2e40af1e0f4445ce8b8df365999d4e01~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-13.jpg
curl -fsSL -o images/schmuck-14.jpg "https://static.wixstatic.com/media/99fa17_dfafa7c484f048498e2d056953ba05aa~mv2.jpeg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-14.jpg
curl -fsSL -o images/schmuck-15.jpg "https://static.wixstatic.com/media/99fa17_e1411c47e1da4dfa985f21efc02b5dfe~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-15.jpg
curl -fsSL -o images/schmuck-16.jpg "https://static.wixstatic.com/media/99fa17_5442a031d3314de3a7196628f8eae661~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-16.jpg
curl -fsSL -o images/schmuck-17.jpg "https://static.wixstatic.com/media/99fa17_5843682269fa4b6693745cfae5cb67eb~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-17.jpg
curl -fsSL -o images/schmuck-18.jpg "https://static.wixstatic.com/media/99fa17_8a5c6544161a4bf1a9062b950a430af1~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-18.jpg
curl -fsSL -o images/schmuck-19.jpg "https://static.wixstatic.com/media/99fa17_83df2f5ac6a749d787678cdeb3b2259f~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-19.jpg
curl -fsSL -o images/schmuck-20.jpg "https://static.wixstatic.com/media/99fa17_b5a048804a1540eaa73ce5ca2bd08053~mv2.jpg/v1/fit/w_1600,h_1600,q_85/img.jpg" && echo schmuck-20.jpg

c1 = cone(1,1,1,'facecolor', 'blue', 'faceAlpha', 0.4)
c2 = cone(1,1,1,'facecolor', 'blue', 'faceAlpha', 0.4)

rotate(c2, [1 0 0], 180)
translate(c2, 0,0,-1)

p = plate([.25,.25,.25,.25],[-1, 1, 1, -1], [-1,-1,1,1],'facecolor','red')

axis square
light
lighting phong
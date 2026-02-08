a = 2
b = 43
print(a/b)
print(a//b)

if a >=18 :
    print(not True)
else:
    print(not False)
    

tupla = (4,5,3)

diccionario = {
    "nomre" : "sofia",
    "edad" : 25,
    "ciudad" : "Buenos Aires",
    "hobbies" : ["leer","escuchar música","viajar"]
}
print(diccionario["nomre"])


lista = ["a","e","i","o","u"]
v = "sofia"
c =0
for char in lista:
    if char in v:
        c+=1
print(c)

for i in range(len(lista)):
    print(i)
    
c =0
while True:
    print(c)
    c +=1
    if c == 3:
        break
    
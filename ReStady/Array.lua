local array1={1,2,3,4,5,6,7,8,9,10}
local array2={{1,2,3},{4,5,6}}
print(#array1)
for index=1, #array1 ,1 do
    print(array1[index])
end

for index=1, #array2 ,1 do
     local temp=array2[index]
    for index2=1, #temp ,1 do
        print(temp[index2])
    end
end


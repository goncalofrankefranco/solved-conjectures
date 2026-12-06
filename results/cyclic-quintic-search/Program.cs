using System.Numerics;
using System.Text;
var nb=new int[10]; var deg=new int[1024]; var stamp=new int[1024]; var baseline=new int[11];
for(int i=0;i<1024;i++){deg[i]=BitOperations.PopCount((uint)i);baseline[deg[i]]++;}
var seen=new HashSet<string>(); var co=new int[11]; int index=0;
using var output=File.CreateText("classes.txt");
foreach(var line in File.ReadLines("graphs.g6")){
 if(line.Length!=9 || line[0]!='I')throw new Exception(line);
 index++; for(int j=0;j<10;j++)nb[j]=1<<j;
 int bit=0;for(int j=1;j<10;j++)for(int i=0;i<j;i++,bit++)if(((line[1+bit/6]-63)&(32>>(bit%6)))!=0){nb[i]|=1<<j;nb[j]|=1<<i;}
 Array.Copy(baseline,co,11);co[0]=0;
 foreach(var closed in nb){int sup=1023^closed; for(int m=sup;m>0;m=(m-1)&sup) if(stamp[m]!=index){stamp[m]=index;co[deg[m]]--;}}
 var key=string.Create(11,co,(buf,v)=>{for(int i=0;i<11;i++)buf[i]=(char)v[i];});
 if(seen.Add(key))output.WriteLine(line+" "+string.Join(",",co));
}
Console.WriteLine($"{index} graphs, {seen.Count} different polynomials");

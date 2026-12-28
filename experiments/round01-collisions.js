// Reproducible finite check. Run with Node.js. This is diagnostic only,
// far below the known exhaustive 10^60 bound; no new global conclusion.
const B=10n**15n,mp=new Map();let total=0;
function choose(n,k){let r=1n;for(let i=1;i<=k;i++)r=r*BigInt(n-i+1)/BigInt(i);return r;}
function sqrt(x){if(x<=1n)return x;let r=1n<<BigInt((x.toString(2).length+1)>>1);for(;;){let s=(r+x/r)>>1n;if(s>=r)return r;r=s;}}
for(let k=3;;k++){
  let n=2*k,c=choose(n,k);if(c>B)break;
  while(c<=B){let ar=mp.get(c);if(!ar)mp.set(c,ar=[]);ar.push([n,k]);total++;
    n++;c=c*BigInt(n)/BigInt(n-k);}
}
const matches=[];
for(const [t,rows] of mp){
  let s=sqrt(8n*t+1n);
  if(s*s===8n*t+1n && s%2n===1n){const n=Number((s+1n)/2n);if(n>=4)rows.push([n,2]);}
  if(rows.length>=2){rows.sort((a,b)=>a[1]-b[1]);matches.push({t:t.toString(),rows,multiplicity:2+rows.reduce((s,[n,k])=>s+(2*k===n?1:2),0)});}
}
matches.sort((a,b)=>BigInt(a.t)<BigInt(b.t)?-1:BigInt(a.t)>BigInt(b.t)?1:0);
console.log({limit:B.toString(),nontrivialEntriesKge3:total,matches});
// CP05: check every offset pair with at least one full prime-power atom in
// each nontrivial collision, including the zero affine-difference case.
const gcd=(a,b)=>{while(b){[a,b]=[b,a%b]}return a<0n?-a:a};
const lcm=(a,b)=>a/gcd(a,b)*b;
const fac=n=>{let s=1n;for(let i=2;i<=n;i++)s*=BigInt(i);return s};
const A=(k,a)=>((k-1-a)%2?-1n:1n)*fac(k)/(fac(a)*fac(k-1-a));
const factor=n=>{let a=[];for(let p=2n;p*p<=n;p++){if(n%p===0n){let q=1n;while(n%p===0n){n/=p;q*=p}a.push(q)}}if(n>1n)a.push(n);return a};
const jets=(k,a,D)=>{let aa=A(k,a),c2=0n,c3=0n;for(let j=0;j<k;j++)if(j!==a){let v=aa*D/BigInt(a-j);c3+=c2*v;c2+=v;}return[c2,c3]};
let checked=0,zeros=0,failures=[];
for(const {t,rows} of matches){const qs=factor(BigInt(t));
  for(let i=0;i<rows.length;i++)for(let j=i+1;j<rows.length;j++){
    let[n,k]=rows[i],[m,l]=rows[j],D=1n;
    for(let h=2;h<=Math.max(k,l);h++)D=lcm(D,BigInt(h));
    for(let a=0;a<k;a++)for(let b=0;b<l;b++){
      let Q=1n;for(const q of qs)if(BigInt(n-a)%q===0n&&BigInt(m-b)%q===0n)Q*=q;
      if(Q===1n)continue;checked++;
      let dif=A(l,b)*BigInt(n-a)-A(k,a)*BigInt(m-b);
      if(dif!==0n){if((D*dif)%(Q*Q)!==0n)failures.push({t,a,b,q:Q.toString()})}
      else{zeros++;let jj=jets(k,a,D),kk=jets(l,b,D);let c=jj[0]-kk[0]||jj[1]-kk[1];if(c===0n||(D*c)%Q!==0n)failures.push({t,a,b,zero:true,q:Q.toString()})}
    }
  }
}
console.log({checkedNonemptyOffsetPairs:checked,zeroAffinePairs:zeros,failures});
if(failures.length)throw Error("CP05 finite diagnostic failed");

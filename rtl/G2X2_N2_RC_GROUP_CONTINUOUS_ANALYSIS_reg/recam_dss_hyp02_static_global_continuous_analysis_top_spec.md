# GROUP-CA top specification

The top captures analyzer inputs into four SA state banks.  It feeds only the
currently scanning SA to the unchanged analyzer and freezes pivot addresses at
each SA's fourth captured Config result for final reconstruction.

```wavejson
{signal:[{name:'state update',wave:'10....'},{name:'SA state bank',wave:'x1....'},{name:'four results frozen',wave:'0....1'}]}
```

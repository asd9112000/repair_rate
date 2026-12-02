# EARLY-CA top specification

The top captures one analyzer-state image for each of four SAs on
`state_update_i`.  It multiplexes the active scan bank to the unchanged
canonical analyzer and uses the selected SA bank for line reconstruction.

```wavejson
{signal:[{name:'state update',wave:'10....'},{name:'captured state',wave:'x1....'},{name:'analyzer select',wave:'x=.=..'}]}
```

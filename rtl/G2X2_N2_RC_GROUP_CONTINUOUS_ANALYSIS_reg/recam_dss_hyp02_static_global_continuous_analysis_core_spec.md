# GROUP-CA core specification

Each state generation scans exactly four canonical slots into the unchanged
80-bit candidate-store.  Completed SA result banks remain frozen while another
SA scans.  After the final fourth capture, the unchanged 81-path selector is
captured on the next edge.

```wavejson
{signal:[{name:'state update',wave:'10.....'},{name:'slot',wave:'x2345..'},{name:'selector capture',wave:'0.....1'}]}
```

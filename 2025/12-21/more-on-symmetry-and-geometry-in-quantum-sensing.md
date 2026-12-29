---
geometry: margin=3cm
mainfont: Libertinus Serif
fontsize: 12pt
summary: "A recipe for symmetry functions, prior ignorance, and globally optimal sensing."
---

# More on symmetry and geometry in quantum sensing

**Jesús Rubio Jiménez**

*Guildford, 21 December 2025*

\vspace{0.7em}

As 2025 comes to a close, a brief note on
[work released earlier this year](../02-21/on-with-global-sensing.html):
*On the role of symmetry and geometry in global quantum sensing*, published in
[Quantum Sci. Technol., 10, 045053](https://doi.org/10.1088/2058-9565/ae08e1).

The core contribution is an **operational recipe to compute symmetry functions** for quantum estimation problems.
These functions are the key objects needed to construct consistent loss functions and, therefore, to fix the optimisation criterion that defines what it means for estimators and POVMs to be optimal.
Within the framework of location-isomorphic metrology, this construction identifies globally optimal strategies.

We show that carrying out this construction amounts, in practice, to identifying the appropriate notion of **prior ignorance**, which can be derived either from physical symmetries or from the geometry of the state space.
This unifies a wide range of practically relevant estimation problems, e.g., rate estimation, thermometry, scale and coherence estimation, well beyond standard phase estimation, which follows a different logic.

![Symmetry- and geometry-informed construction of loss functions.](2025-10-qst-flowchart.jpg){.wide alt="Flowchart of the symmetry- and geometry-informed construction of loss functions"}

Once the optimality criterion is fixed in this way, **symmetry-informed adaptive quantum sensing algorithms** follow naturally, providing globally optimal estimators and measurement strategies under finite data and realistic experimental constraints.

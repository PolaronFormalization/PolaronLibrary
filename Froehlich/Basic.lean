module

public import MathPhys.QFT.ParticleField.Basic

/-!
# State spaces of the Fröhlich model

The model uses one particle in three-dimensional Euclidean space coupled to
a bosonic field. The model's state spaces are aliases of the general
particle-field and Fock constructions, not new copies of them.
The canonical coupling parameter is a nonnegative real `α`.
-/

@[expose] public section

noncomputable section

namespace Froehlich

/-- The common position and momentum space. -/
abbrev Momentum := Fock.Momentum

/-- The one-phonon Hilbert space. -/
abbrev OneParticleSpace := Fock.OneParticleSpace

/-- The Hilbert space for a fixed total momentum. -/
abbrev FockSpace := Fock.Space

/-- The full position-space Hilbert space. -/
abbrev HilbertSpace := ParticleField.Space

end Froehlich

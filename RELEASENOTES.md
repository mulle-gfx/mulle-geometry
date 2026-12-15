## 0.2.0




* document `FetchContent/add_subdirectory` integration so a plain ``target_link_libraries`` consumer finds the installed-style ``<mulle-geometry/mulle-geometry.h>`` header
* document `CAQuadraticBezierSplit` (De Casteljau split at t into [0,t] and [t,1]) in the API index
* simplify the cmake install recipe around a shared ``PREFIX_DIR`` and ``MULLE_SDK_PATH``



* the gouraud demo now caches its texture image in the `CGContext` under a
  resource key, so the image is owned by the context, outlives the current
  frame, and is recreated when the context changes instead of leaving a raw
  pointer to an autoreleased `CGImage` dangling across frames


feature: correct affine rotation and add quadratic bezier splitting

* add CAQuadraticBezierSplit() for a De Casteljau split of a quadratic bezier at a parameter into its [0,t] and [t,1] sub-curves
* CGRectRotate() now rotates a rectangle around its own centre instead of around the negated centre
* CGRectApplyAffineTransform() returns the true bounding box for rotation, skew and mirroring; translation and positive scaling keep the previous fast, bit-identical path
* rotation snapping now recognises all four quarter turns, so a full turn no longer drifts and grows an axis-aligned rect


### 0.1.1

Various small improvements

## 0.1.0



feature: add cubic bezier navigation, rotation sweep, and affine decomposition helpers

* new CACubicBezierGetTangent, CACubicBezierSplit (De Casteljau), and CACubicBezierGetPose APIs for evaluating bezier direction and splitting curves
* new CARotationGetSweep and CAAngleShortestRotationToAngle helpers for arc tracing and animation
* CGAffineTransformDecompose splits a transform into scale/rotation/skew/translation; add CGVectorApplyAffineTransform and CGVectorNormalize/Perpendicular helpers
* **BREAKING**: CADirectionTurn180CounterClockWise renamed to CADirectionTurn180
* rotation/angle normalization reworked to drop -0.0 edge cases; fixes for CASlopeToAngle and CAHourToRotation asserts
* cross-platform test stdout baselines (darwin/windows/linux) and new angle roundtrip, float, and pose tests

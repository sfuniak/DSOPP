#ifndef DSOPP_SRC_ENERGY_PROBLEMS_LOCAL_PARAMETERIZATION_S2_HPP_
#define DSOPP_SRC_ENERGY_PROBLEMS_LOCAL_PARAMETERIZATION_S2_HPP_

#include <ceres/sphere_manifold.h>

namespace dsopp {
namespace energy {
namespace problem {
using LocalParameterizationS2 = ceres::SphereManifold<3>;
}  // namespace problem
}  // namespace energy
}  // namespace dsopp

#endif  // DSOPP_SRC_ENERGY_PROBLEMS_LOCAL_PARAMETERIZATION_S2_HPP_

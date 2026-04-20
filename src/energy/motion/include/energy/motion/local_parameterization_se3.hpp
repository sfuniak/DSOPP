#ifndef DSOPP_SRC_ENERGY_PROBLEMS_LOCAL_PARAMETERIZATION_SE3_HPP_
#define DSOPP_SRC_ENERGY_PROBLEMS_LOCAL_PARAMETERIZATION_SE3_HPP_

#include <ceres/manifold.h>
#include <sophus/se3.hpp>

namespace dsopp {
namespace energy {
namespace motion {
/** \brief Class for parameterization of the SE3 transformation
 *
 * In ceres SE3 transformation has 7dof : 4 for rotation and 3 for translation.
 * In fact SE3 has 6dof. This class is used to conversion to local parameters.
 */
class LocalParameterizationSE3 : public ceres::Manifold {
 public:
  virtual ~LocalParameterizationSE3() {}

  /**
   * SE3 plus operation for Ceres
   * T * exp(x)
   *
   * @param T_raw transformation
   * @param delta_raw addition
   * @param[out] T_plus_delta_raw sum
   * @return true
   */
  virtual bool Plus(double const* T_raw, double const* delta_raw, double* T_plus_delta_raw) const override {
    Eigen::Map<Sophus::SE3d const> const T(T_raw);
    Eigen::Map<Sophus::Vector6d const> const delta(delta_raw);
    Eigen::Map<Sophus::SE3d> T_plus_delta(T_plus_delta_raw);
    T_plus_delta = T * Sophus::SE3d::exp(delta);
    return true;
  }

  /**
   * Jacobian of SE3 plus operation for Ceres
   * Dx T * exp(x)  with  x=0
   *
   * @param T_raw transformation
   * @param[out] jacobian_raw jacobian
   * @return true
   */
  virtual bool PlusJacobian(double const* T_raw, double* jacobian_raw) const override {
    Eigen::Map<Sophus::SE3d const> T(T_raw);
    Eigen::Map<Eigen::Matrix<double, 7, 6, Eigen::RowMajor>> jacobian(jacobian_raw);
    jacobian = T.Dx_this_mul_exp_x_at_0();
    return true;
  }

  virtual bool Minus(double const* y_raw, double const* x_raw, double* y_minus_x_raw) const override {
    Eigen::Map<Sophus::SE3d const> const y(y_raw);
    Eigen::Map<Sophus::SE3d const> const x(x_raw);
    Eigen::Map<Sophus::Vector6d> y_minus_x(y_minus_x_raw);
    y_minus_x = (x.inverse() * y).log();
    return true;
  }

  virtual bool MinusJacobian(double const* x_raw, double* jacobian_raw) const override {
    Eigen::Matrix<double, 7, 6, Eigen::RowMajor> plus_jacobian;
    PlusJacobian(x_raw, plus_jacobian.data());
    Eigen::Map<Eigen::Matrix<double, 6, 7, Eigen::RowMajor>> jacobian(jacobian_raw);
    jacobian = (plus_jacobian.transpose() * plus_jacobian).ldlt().solve(plus_jacobian.transpose());
    return true;
  }
  /**
   * Number of global parameters
   *
   * @return number of global parameters
   * */
  virtual int AmbientSize() const override { return Sophus::SE3d::num_parameters; }
  /**
   * Number of local parameters
   *
   * @return number of local parameters
   * */
  virtual int TangentSize() const override { return Sophus::SE3d::DoF; }
};
}  // namespace motion
}  // namespace energy
}  // namespace dsopp

#endif  // DSOPP_SRC_ENERGY_PROBLEMS_LOCAL_PARAMETERIZATION_SE3_HPP_

// The basic New Keynesian model (PINAR DENIZ)
//------------------------------------------
// Preamble
//------------------------------------------
// Variables
var pi y i  a v rn; 
varexo eps_v eps_a;

// Parameters
parameters beta epsilon theta sigma rho phi alpha phi_pi phi_y eta PSI_yan THETA lambda kappa rho_v rho_a;

//------------------------------------------
// Model
//------------------------------------------
model(linear);
// Taylor-Rule
i = phi_pi*pi+phi_y*y+v; // eq'n. (25), p. 50 rho is gone since i is deviation from SS (i=rho in SS)

// IS-Equation
y = y(+1)-1/sigma*(i-pi(+1)-rn); // y is output gap (22)
rn = sigma*PSI_yan*(a(+1)-a); // natural rate of interest (23) rho is gone since rn is deviation from SS (rn=rho in SS)

// Phillips Curve
pi = beta*pi(+1)+kappa*y; // (21)

// Autoregressive Error
a = rho_a*a(-1) + eps_a; // technology shock (28)
v = rho_v*v(-1) + eps_v; // shock to i (bottom p. 50)

end;

shocks;
var eps_v = 0.0625;
var eps_a = 0.0625;
end;

//

estimated_params;
alpha, beta_pdf, 0.33, 0.02;
sigma, normal_pdf, 1, 0.002;
phi, normal_pdf, 1, 0.002;
beta, beta_pdf, 0.99, 0.002;
eta, normal_pdf, 4, 0.003;
PSI_yan , gamma_pdf, 3/13, 0.2;
THETA , beta_pdf, 0.25, 0.02;
lambda , gamma_pdf, 0.20 , 0.0002;
kappa , gamma_pdf, 1.3 , 0.002;
rho , beta_pdf, 0.01, 0.001;
theta, beta_pdf, 0.66, 0.002;
phi_pi, normal_pdf, 1.5, 0.003;
phi_y, beta_pdf, 0.125, 0.002;
epsilon,normal_pdf, 6, 0.003;
rho_v, beta_pdf, 0.5, 0.05;
rho_a, beta_pdf, 0.9, 0.05;
stderr eps_a, inv_gamma_pdf, 0.01, inf;
stderr eps_v, inv_gamma_pdf, 0.01, inf;
end;

varobs y pi;

estimation(datafile='odev2_adjdata.xlsx',mh_replic=2000,mh_nblocks=2,mh_drop=0.45,mh_jscale=0.8,mode_compute=6);
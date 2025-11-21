clc
clear all
Td_fr = 1e-4; % период обсчета регуляторов тока aka период ШИМ
motor.zp = single(24); % число пар полюсов
vmp.ud_0 = single(0.05); % начальное значение напряжения, d-ось
vmp.ud_1 = single(0.15); % конечное значение напряжения, d-ось
vmp.uq = single(0); % задание по q-оси
vmp.f_0 = single(0); % начальное значение частоты вращения
vmp.f_1 = single(5); % конечное значение частоты вращения
vmp.t = single(5); % время нарастания от ud_0 до ud_1 и от f_0 к f_1
vmp.t_p = single(2);
vmp.uq = single (5);
meandr_period = single(0.3);
theta_period = single(5.0);
ENABLE = single(1);

phas.discr_num = single(2^24); % число дискрет датчика положения
phas.diskr_random = single(14550900);
phas.zp = single(24); % число пар полюсов
phas.offset = 368280;
phas.test = phas.discr_num / phas.zp / 8;
phas.top = 0.1;
phas.period = 0.15;
phas.speed_counter = 20;
phas.f = 1/Td_fr;

reg.Kob = 77.0578;
reg.Te = 0.0052;
reg.Tu = 0.003;

reg.Kp = reg.Te / (reg.Tu * reg.Kob);
reg.Ki = 1 / (reg.Tu * reg.Kob);
%%
syms Kob_ Te_ Tt_ s
Ww = 1/(Tt_*s);
Wob = Kob_/(Te_*s+1);
Wreg = Ww / Wob;
disp(collect(Wreg,s))
# FallRecoveryScope
MATLAB/Simulink inverted pendulum model that studies how longer neural delay and reduced ankle strength affect recovery after a push using a PD controller.

![Heat map of max survivable push](Figures/HeatMap.png)
*Figure 1: Heat map portraying the impact that neural delay and ankle strength have on the maximum push torque a person can recover from without falling.*



## Motivation:
Falls amongst older adults are a big issue that impact the individual through various physical factors from minor scrapes to life-threatening injuries that can lead to diminishing mobility. I created this repository to emphasize the importance of studying neural delay and physical strength and how both these factors can prevent falls. For adults 65 and older, falls are the leading cause of injury with reports that 1 in 4 older adults report falling every year while recently having 78.4 per 100,000 older adult deaths to falls in 2024 (CDC, 2024).



## Model:
![Simulink Model of standing balance](Figures/SimulinkPendulum.png)

*Figure 2: Simulink model of standing balance that incorporates gravity, ankle, and push torques applied at the ankle that are summed and integrated twice to give lean angle which feeds back to a torque-limited PD controller through a neural delay.*

The model of an inverted pendulum was chosen as it is the standard model for quiet standing (Winter, 1995). For the balancing ankle force and neural delay considerations, the design implements a delayed feedback controller which is used to adequately describe human postural control (Peterka, 2002). Active control is much needed and passive ankle stiffness is not enough to balance from a disturbance (Loram & Lakie, 2002). 

### Parameters
| Symbol | Description | Value | Units |
| --- | --- | --- | --- |
| m | body mass | 70 | kg |
| g | gravity | 9.8 | m/s^2 |
| h | center of mass height above ankle | 0.95 | m |
| J | moment of inertia about the ankle | 63.2 | kg\*m^2 |
| Kp, Kd | controller gains | 1000, 300 | N\*m/rad, N\*m\*s/rad|
| Baseline tau | baseline neural delay | 150 | ms |
| Baseline Upper_Bound / Lower_Bound | ankle torque limits (backwards and forwards) | +35 / -100 | N\*m |
| t | push duration | 0.2 | s |
| theta | fall threshold | 90 | degrees |

Note: Variables m,g,h,j,Kp,Kd,t, and theta are fixed model properties and can be changed in the Simulink model




## Methods:
For the sweep design, the model alters the variables push (the torque caused by the disturbance), tau (neural delay), and Upper_Bound and Lower_Bound (the limits inside the PD saturation that control the maximum torque the ankle can apply). The push variable is analyzed between a 10 N\*m torque to a 110 N\*m torque with 10 N\*m steps in between. The tau variable is analyzed from 100ms to 200ms with 10ms steps. A neural response of 100 to 200 ms is typical for healthy young adults with 170ms being a commonly reported value (Zelei et al., 2021; Peterka, 2002). Automatic postural muscle responses can occur between 70 and 130 ms (Weerdesteyn et al., 2008). Since the force still has to build up after the automatic response, an optimistic low bound of 100ms is faster than a normal human. The simulation uses a baseline neural response of 150ms. Older adults are linked with having delayed muscle responses (Woollacott et al., 1986). The Upper_Bound and Lower_Bound baseline limit variables were set to 35 N\*m and -100 N\*m respectively and were reduced to 50% in 10% steps.

As far as the simulation, the simulation outputs the lean angle but stops when the angle surpasses 90 degrees. This stop is signalled as a subject fall. There are a total of 66 conditions (11 neural delays x 6 strength levels) and 726 total simulations (66 conditions x 11 push sizes).



## Results:
![Reaction Time vs. Peak Lean Angle After a Shove](Figures/DelayVsAngle.png)

*Figure 3: This figure compares how neural delay affects the maximum lean angle before falling with incremental torque pushes. The graph displays the shorter neural delay correlating with lower maximum lean angles for a given shove torque. Maximum lean angle for 100ms went up to around 6 degrees and up to a 100 N\*m push while 200ms could only withstand up to a 20 N\*m push and peaked maximum of 1.8 degree angle. Simulations that ended with a fall have no maximum lean angle, and a blank spot on the graph for a neural delay at a torque level indicates a fall. The values were all calculated with set Upper_Bound and Lower_Bound values of 35 and -100 N\*m respectively.*


![Reaction Time vs. Maximum Shove Torque](Figures/DelayVsTorque.png)

*Figure 4: This figure compares neural delay with maximum shove torque recovery. The graph indicates the trend of increasing neural delay decreases the capability to recover from a higher torque. Maximum push recovery falls from 100 N\*m at 100ms to 20 N\*m at 200ms. The steep drop past 170ms also matches the critical reflex delay predicted for balance control (Stepan & Kollar, 2000). The values were all calculated with set Upper_Bound and Lower_Bound values of 35 and -100 respectively.*


![Strength vs. Maximum Shove Torque](Figures/StrengthVsTorque.png)

*Figure 5: This figure compares ankle strength with maximum shove torque recovery. The graph showcases as the ankle strength decreases from the baseline, the maximum recovery tends to decrease. These strength results also agree with modeling work indicating that plantarflexor strength is needed in non-stepping recovery (Koushyar et al., 2019). Maximum push recovery falls from 80 N\*m at max ankle strength to 40 N\*m at half as much ankle strength. The values were all calculated with a set tau value of 150ms.*


## Limitations:
Limitations of the model structure include treating the body as a rigid rod pivoting about the ankle like an inverted pendulum. Humans, on the other hand, also bend their hips and knees and can even take steps forward to aid in recovery from a fall. This simulation only describes having both feet planted and most likely underestimates maximum push that a human can recover from. Turning also is not included and the model does not simulate the toes curling but assumes the foot stays flat. 

As far as the PD controller, the nervous system can not be represented by just a fixed PD controller. The nervous system is far more complex that can adapt to so many different physical changes. Also, a single delay can not represent all sensing and nerve delays since they vary by system to system and moment by moment.

For parameters, the body size is a big limitation to this study. The model keeps a constant 70kg mass and 0.95m center of mass height. Changing these parameters would impact resulting recoverable push torques amongst different heights and weights. The way strength is calculated is just a simple model of decreasing maximum force in the sagittal direction by 10% forwards and backwards. This does not truly account for aging as older adults' muscles also can be affected by how fast they can apply and build up their max force.

For the experiment, there was just a simple 0.2s push from behind that occurs once in the simulation. There was no testing of altering times or pushing from the front which would make it a lot harder to recover with less maximum ankle torque able to be applied in that opposing direction. The model is also not validated with human data as it's a simulation and predictions were not tested with measured recoveries.



## Future Work:
In the future, I want to fully design and prototype an ankle orthosis to help assist demographics with conditions or health issues that are linked with proneness to falling. The goal of this device is to apply a torque at the ankle opposite to the torques applied by gravity and the initial push to decrease the amount of force required to recover from a push. The device will incorporate an IMU and a motor designed to quickly apply a sustained torque at the ankle when noticing a fall. Comparing to this simulated data, strength and neural delay are two big factors that should increase the maximum recoverable push torque.


## How to Run:
### 1. Requirements

- MATLAB R2025b and Simulink

- Toolboxes: Simulink, Simulink Control Design (Optional to run PID tuner)
### 2. Getting the code
- Make a copy of the repository or download the zip

### 3. Running it
- Open MATLAB and set the current folder to the repository's top folder
- Open one of the scripts in the experiments folder and either click run or type the name of the script in the command window
- The script loads the parameters, runs the simulink simulation, and plots the figure

### 4. Output + Run Times
| File | Displayed Figure | Run Time |
|---|---|---|
| RunAll.m | All graphs + Heat map | ~3 minutes |
| ReactionVsAngle.m | ReactionVsAngle.png | ~20 seconds |
| ReactionVsTorque.m | ReactionVsTorque.png | ~20 seconds |
| StrengthVsTorque.m | StrengthVsTorque.png | ~20 seconds |
| ContourPlot.m | HeatMap.png | ~2 minutes |




### 5. Changing Settings
- To alter the variables taus, push, Upper_Bound, and Lower_Bound parameters— open the BalanceParams.m script located in the model folder. This is where you can change these values. Keep in mind the units of taus is in seconds and the units of the bounds and push are in Newton-meters.
- To change body or control parameters, open the Simulink model in the Model folder and edit the set value in their block

### 6. Troubleshooting
- "Undefined function or variable" means the current MATLAB folder is not the repository's root or model/ is not in the path
- "Model cannot be opened" means the MATLAB release is older than the model was saved



## References
- Centers for Disease Control and Prevention. (2024, October 28). Older adult falls data. Older Adult Fall Prevention. https://www.cdc.gov/falls/data-research/index.html
- Koushyar, H., Bieryla, K. A., Nussbaum, M. A., & Madigan, M. L. (2019). Age-related strength loss affects non-stepping balance recovery. PlOS One, 14(1), e0210049. PubMed Central. https://doi.org/10.1371/journal.pone.0210049
- Loram, I. D., & Lakie, M. (2002). Direct measurement of human ankle stiffness during quiet standing: The intrinsic mechanical stiffness is insufficient for stability. The Journal of Physiology, 545(3), 1041–1053. https://doi.org/10.1113/jphysiol.2002.025049
- Peterka, R. J. (2002). Sensorimotor integration in human postural control. Journal of Neurophysiology, 88(3), 1097–1118. https://doi.org/10.1152/jn.2002.88.3.1097
- Stepan, G., & Kollár, L. E. (2000). Balancing with reflex delay. Mathematical and Computer Modelling, 31(4–5), 199–205. https://eprints.hud.ac.uk/id/eprint/16096/
- Weerdesteyn, V., Laing, A. C., & Robinovitch, S. N. (2008). Automated postural responses are modified in a functional manner by instruction. Experimental Brain Research, 186(4), 571–580. PubMed Central. https://doi.org/10.1007/s00221-007-1260-1
-  Winter, D. A. (1995). Human balance and posture control during standing and walking. Gait & Posture, 3(4), 193–214. [https://www.sciencedirect.com/science/article/abs/pii/0966636296828499](https://doi.org/10.1016/0966-6362(96)82849-9)
- Woollacott, M. H., Shumway-Cook, A., & Nashner, L. M. (1986). Aging and posture control: Changes in sensory organization and muscular coordination. The International Journal of Aging and Human Development, 23(2), 97–114. https://doi.org/10.2190/vxn3-n3rt-54jb-x16x
- Zelei, A., Milton, J., Stepan, G., & Insperger, T. (2021). Response to perturbation during quiet standing resembles delayed state feedback optimized for performance and robustness. Scientific Reports, 11(1), 11392. https://doi.org/10.1038/s41598-021-90305-4

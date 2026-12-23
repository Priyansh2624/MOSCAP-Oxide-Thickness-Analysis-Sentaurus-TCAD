Device "MOS" {

  ###########################################################

  # 1. File and Output Setup

  ###########################################################

  File {

      Grid    = "moscap_fps.tdr"    # Mesh structure file from sprocess

      Plot    = "moscap_N"         # Output plot prefix

      Parameter= "moscap_N"             # Optional parameter set name

      Current = "moscap"           # Current data output

  }



  ###########################################################

  # 2. Electrical Contacts (Electrodes)

  ###########################################################

  Electrode {

      { Name = "gate" Voltage = 0.0 }

      { Name = "body" Voltage = 0.0 }

  }



  ###########################################################

  # 3. Physical Models

  ###########################################################

  Physics {

      Fermi                  # Enables Fermi–Dirac statistics

      EffectiveIntrinsicDensity( OldSlotboom ) # Improved carrier statistics



      Mobility(                # Carrier mobility models

        DopingDep                # Doping-dependent mobility
        eHighFieldsaturation( GradQuasiFermi ) # Electron high-field saturation

        hHighFieldsaturation( GradQuasiFermi ) # Hole high-field saturation

        Enormal               # Normal electric field dependence

    )



    Recombination(                # Carrier recombination models

        SRH( DopingDep TempDependence ) # Shockley–Read–Hall with T dependence

    )

}



###########################################################

# 4. Quantities to be Plotted (Results to extract)

###########################################################

Plot {

    # Carrier densities and currents

    eDensity hDensity

    TotalCurrent/Vector eCurrent/Vector hCurrent/Vector

    eMobility hMobility

    eVelocity hVelocity

    eQuasiFermi hQuasiFermi



    # Temperature fields

    eTemperature Temperature hTemperature



    # Electric fields and potential

    ElectricField/Vector Potential SpaceCharge



    # Doping information

    Doping DonorConcentration AcceptorConcentration



    # Recombination and generation

    SRH Band2BandGeneration Auger

    ImpactIonization eImpactIonization hImpactIonization
    # Driving forces

    eGradQuasiFermi/Vector hGradQuasiFermi/Vector

    eEparallel hEparallel eENormal hENormal



    # Band structure information

    BandGap BandGapNarrowing Affinity

    ConductionBand ValenceBand eQuantumPotential

}



###########################################################

# 5. Numerical Solver Settings

###########################################################

Math {

    RelErrControl

    Digits = 5

    ErrRef(electron) = 1.e10

    ErrRef(hole)      = 1.e10

    Iterations = 20

    Notdamped = 100

    Method = Blocked

    SubMethod = Super

    ACMethod = Blocked

    ACSubMethod = Super

}



###########################################################

# 6. Output File Names

###########################################################

File {

    Output = "moscap@node@"          # DC and AC data output prefix

    ACExtract = "moscap@node@"        # AC extraction results

}



###########################################################
# 7. Circuit Connections (System Definition)

###########################################################

System {

    # Physical device instance

    MOS nmos1 ( "body" = b "gate" = g )



    # External voltage sources

    Vsource_pset vb (b 0) { dc = 0.0 } # Body bias (grounded)

    Vsource_pset vg (g 0) { dc = 0.0 } # Gate bias (swept)

}



###########################################################

# 8. Solution Sequence

###########################################################

Solve {



    # Step 1 — Initial potential solution

    NewCurrentPrefix = "init_"

    Coupled(Iterations = 100) { Poisson }



    # Step 2 — Equilibrium (DC bias)

    Coupled { Poisson Electron Hole }



    # Step 3 — DC sweep (Vg from 0 → -3 V)

    Quasistationary (

         InitialStep = 0.1

         Increment = 1.3

         MaxStep     = 0.5

         MinStep     = 1.e-5

         Goal { Parameter = vg.dc Voltage = -3.0 }

    ){

         Coupled { Poisson Electron Hole }

    }
        # Step 4 — AC Analysis (Vg from -3 V → +3 V)

        NewCurrentPrefix = ""

        Quasistationary (

             InitialStep = 0.01

             Increment = 1.3

             MaxStep       = 0.05

             MinStep       = 1.e-5

             Goal { Parameter = vg.dc Voltage = 3.0 }

        ){

             ACCoupled (

                  StartFrequency = 1E6     # 1 MHz AC frequency

                  EndFrequency = 1E6

                  NumberOfPoints = 1

                  Decade

                  Node(g b)            # Capacitance between gate and body

                  Exclude(vg vb)

                  ACCompute (Time = (Range = (0 1) Intervals = 40))

             ){

                  Poisson Electron Hole

             }

        }

    }

}

###############################################################

# End of File

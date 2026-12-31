Class {
	#name : 'BaselineOfBAStEcosystem',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfBAStEcosystem',
	#package : 'BaselineOfBAStEcosystem'
}

{ #category : 'baselines' }
BaselineOfBAStEcosystem >> baseline: spec [

  <baseline>
  spec for: #pharo do: [
      self projectSpecs do: [ :projectSpec |
          | projectName baselineName version dependencyName |
          projectName := projectSpec first.
          baselineName := projectSpec second.
          version := projectSpec third.
          dependencyName := '<1s>-Development' expandMacrosWith: projectName.
          spec
            baseline: baselineName
            with: [
                spec repository:
                    ( 'github://ba-st/<1s>:<2s>' expandMacrosWith: projectName with: version ) ];
            project: dependencyName copyFrom: baselineName with: [ spec loads: 'Development' ];
            group: 'CI' with: dependencyName
        ]
    ]
]

{ #category : 'accessing' }
BaselineOfBAStEcosystem >> projectClass [

	^ MetacelloCypressBaselineProject
]

{ #category : 'baselines' }
BaselineOfBAStEcosystem >> projectSpecs [

  ^ #(
    #( 'Buoy' 'Buoy' 'v9' )
    #( 'Bell' 'Bell' 'v5' )
    #( 'Launchpad' 'Launchpad' 'v9' )
    #( 'Hyperspace' 'Hyperspace' 'v9' )
    #( 'Stargate' 'Stargate' 'v13' )
    #( 'Superluminal' 'Superluminal' 'v10' )
    #( 'Stargate-Consul' 'StargateConsul' 'v9' )
    #( 'Sagan' 'Sagan' 'v13' )
    #( 'Ansible' 'Ansible' 'v6' )
    #( 'Mole' 'Mole' 'v5' )
    #( 'Stardust' 'Stardust' 'v3' )
    #( 'Cannon' 'Cannon' 'v3' )
    #( 'Aconcagua' 'Aconcagua' 'v12' )
    #( 'Chalten' 'Chalten' 'v12' )
    #( 'Kepler' 'Kepler' 'v9' )
    #( 'Boardwalk' 'Boardwalk' 'v9' )
    #( 'RenoirSt' 'RenoirSt' 'v10' )
    #( 'Willow' 'Willow' 'v17' )
    #( 'Willow-JQueryUI' 'WillowJQueryUI' 'v15' )
    #( 'Willow-Bootstrap' 'WillowBootstrap' 'v16' )
    #( 'Willow-Auth0' 'WillowAuth0' 'v6' )
    #( 'Willow-SemanticUI' 'WillowSemanticUI' 'release-candidate' )
    #( 'Willow-Mixpanel' 'WillowMixpanel' 'v8' )
    #( 'Willow-SpinKit' 'WillowSpinKit' 'v12' )
    #( 'Willow-Playground' 'WillowPlayground' 'release-candidate' )
  )
]

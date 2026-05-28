#!/usr/bin/env nextflow

/*
 * Use echo to print 'Hello World!' to a file
 */
process sayHello {
    input:
    val greeting

    output:
    // Process output
    path 'output.txt'

    script:
    """
    echo '${greeting}' > output.txt
    """
}

/*
 * Pipeline parameters
 */
params.input = 'Hello'

workflow {
    main:
    // Emit a greeting
    sayHello(params.input)

    publish:
    // Publish output from the work dir
    sayHello_output = sayHello.out
}

output {
    // Define where to publish the output and copy it (instead of linking)
    sayHello_output {
        path 'hello'
        mode 'copy'
    }
}

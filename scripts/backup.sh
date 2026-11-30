#!/bin/bash
# Back up the n8n data directory to a dated archive in the home directory.

tar -czf ~/n8n-backup-$(date +%Y%m%d).tar.gz ~/n8n/n8n-data/

# List backups
ls -lh ~/n8n-backup-*.tar.gz

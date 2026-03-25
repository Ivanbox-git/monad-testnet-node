#!/bin/bash
# Monad Node Setup - v0.13.0
# Strict restart script for Execution and Consensus

echo "Stopping processes..."
sudo systemctl stop monad
sudo systemctl stop monad-bft

echo "Clearing corrupted databases..."
sudo rm -rf /home/monad/monad-bft/ledger/*
sudo rm -rf /home/monad/monad-bft/state/*

echo "Starting BFT and Monad services..."
sudo systemctl start monad-bft
sudo systemctl start monad

echo "Node restarted. Check logs: journalctl -u monad -f -n 20 -o cat"

# Learning logistic regression classification: Hand-tuning weights and biases
_Prepared for Ling 531 Information Retrieval, October 2025_
Eric Jackson

This notebook is intended to help you see the similarities between the multinomial Naive Bayes classification model and the Rocchio vectorspace model.

## Learning objectives

By working through this notebook, students will develop an intuitive sense for how multinomial Naive Bayes models separate the datapoints that represent distinct classes with a planar decision surface, just like Rocchio vector space models do. Students will be able to explain why these types of models perform best when the **contiguity hypothesis** describes the data that is being classified.

## Prerequisites

**You should be using the Linux development environment you set up at the beginning of the course**.  From your Ubuntu environment, ensure that you have ...

- [`docker`](https://parsertongue.org/tutorials/ubuntu-install-docker/)

- A modern web browser
  - Ex. Firefox or Chrome/Chromium


## Getting started

This assignment is intended to be run using [`docker`](https://docs.docker.com/install/). Unlike some of the other Docker-based resources in this course, this notebook will be run using `docker-compose`.

You will need to copy this repository to your development environment, using whatever method you normally use (HTTPS, SSH, GitHub CLI).

## Running the notebook

```bash
# NOTE: this incantation assumes you're running the command 
# from the project root (i.e., the directory containing this README). 

docker compose up
```
(This uses the V2 `docker compose`, not the V1 `docker-compose`. To check which version you are using, you can type `docker compose version` or, if this produces an error, `docker-compose --version`.)

**From within your Linux VM**, open your browser to [http://localhost:7777/?token=UAMSHLT](http://localhost:7777/?token=UAMSHLT) , navigate to the `/work/` folder and open the interactive notebook.

In order for the interactive visualizations to display properly, I recommend that your first step after opening the notebook is to select "Kernel" > "Restart kernel and run all cells". Then you can read through the notebook and try the activities from start to finish.

## Unfamiliar with `docker`?

You may find these links useful:

- https://parsertongue.org/tutorials/docker-intro
- https://parsertongue.org/tutorials/containers-intro

### Removing old docker containers, images, etc.

If you want to save some space on your machine by removing images and containers you're no longer using, [see the instructions here](https://docs.docker.com/config/pruning/).  As always, use caution when deleting things.

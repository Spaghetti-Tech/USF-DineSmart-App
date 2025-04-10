import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  setRating(e){
    const rating = e.currentTarget.dataset.rating
    const ratingInput = e.currentTarget.parentNode.querySelector('input[data-rating-target="rating"]')

    const stars = e.currentTarget.parentNode.querySelectorAll('[data-rating-target="star"]')
    console.log("stars ", stars)
    stars.forEach(star => {
        if(star.dataset.rating <= rating){
            star.classList.remove('fill-gray-300')
            star.classList.add('fill-amber-300')
        }
        else{
            star.classList.remove('fill-amber-300')
            star.classList.add('fill-gray-300')
        }
    });

    if(ratingInput){
        ratingInput.value = rating;
    }
  }
}

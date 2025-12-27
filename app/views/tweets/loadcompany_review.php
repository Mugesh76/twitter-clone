<?php $tweets = $data['tweets'];
$user = $data['user'];
//print_r($tweets); exit;
?>
<?php if (empty($tweets)) : ?>
  <p class="center-align">No Review from you yet.</p>
<?php else : ?>
  <?php foreach ($tweets as $tweet) : ?>

    <div class="card horizontal no-shadow">
      <div class="card-image">
        <a href="#" class="white-text"><span class="avatar"><i class="fa fa-user fa-2x circle"></i></span></a>
      </div>
      <div class="card-stacked">
        <div class="card-content">

          <p class="tweet-body"><?php echo h($tweet->review); ?> <span style="color:red; float:right;"> <?php echo h($tweet->result_dominated); ?></span><br><span style="color:blue; text-align:right;">Star Rating :

              <?php echo h($tweet->starreview);
              if (h($tweet->starreview) == 1) {
              ?>
                <div class="rate active">

                  <input type="radio" id="star1" name="rate" value="1" />
                  <label for="star1" title="text">1 star</label>
                </div>
              <?php
              } elseif (h($tweet->starreview) == 2) {
              ?>
                <div class="rate active">

                  <input type="radio" id="star2" name="rate" value="2" />
                  <label for="star2" title="text">2 stars</label>
                  <input type="radio" id="star1" name="rate" value="1" />
                  <label for="star1" title="text">1 star</label>
                </div>
              <?php
              } elseif (h($tweet->starreview) ==3) {
              ?>
                <div class="rate active">
                  <input type="radio" id="star3" name="rate" value="3" />
                  <label for="star3" title="text">3 stars</label>
                  <input type="radio" id="star2" name="rate" value="2" />
                  <label for="star2" title="text">2 stars</label>
                  <input type="radio" id="star1" name="rate" value="1" />
                  <label for="star1" title="text">1 star</label>
                </div>
              <?php
              } elseif (h($tweet->starreview) ==4) {
              ?>
                <div class="rate active">

                  <input type="radio" id="star4" name="rate" value="4" />
                  <label for="star4" title="text">4 stars</label>
                  <input type="radio" id="star3" name="rate" value="3" />
                  <label for="star3" title="text">3 stars</label>
                  <input type="radio" id="star2" name="rate" value="2" />
                  <label for="star2" title="text">2 stars</label>
                  <input type="radio" id="star1" name="rate" value="1" />
                  <label for="star1" title="text">1 star</label>
                </div>
              <?php
              }  elseif (h($tweet->starreview) ==5) {
              ?>
                <div class="rate active">
                <input type="radio" id="star5" name="rate" value="5" />
                  <label for="star5" title="text">5 stars</label>
                  <input type="radio" id="star4" name="rate" value="4" />
                  <label for="star4" title="text">4 stars</label>
                  <input type="radio" id="star3" name="rate" value="3" />
                  <label for="star3" title="text">3 stars</label>
                  <input type="radio" id="star2" name="rate" value="2" />
                  <label for="star2" title="text">2 stars</label>
                  <input type="radio" id="star1" name="rate" value="1" />
                  <label for="star1" title="text">1 star</label>
                </div>
              <?php
              } else {
              ?>
                <div class="rate">
                  <input type="radio" id="star5" name="rate" value="5" />
                  <label for="star5" title="text">5 stars</label>
                  <input type="radio" id="star4" name="rate" value="4" />
                  <label for="star4" title="text">4 stars</label>
                  <input type="radio" id="star3" name="rate" value="3" />
                  <label for="star3" title="text">3 stars</label>
                  <input type="radio" id="star2" name="rate" value="2" />
                  <label for="star2" title="text">2 stars</label>
                  <input type="radio" id="star1" name="rate" value="1" />
                  <label for="star1" title="text">1 star</label>
                </div>
              <?php
              } ?>
            </span></p>
        </div>

      </div>
    </div>
<?php endforeach;
endif; ?>
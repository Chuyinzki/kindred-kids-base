import { Coffee } from "lucide-react";

const VENMO_URL = "https://account.venmo.com/u/Chuyinzki";

const SupportBlurb = () => (
  <div className="flex items-start justify-center gap-2 text-center text-sm text-muted-foreground">
    <Coffee className="mt-0.5 h-4 w-4 shrink-0 text-primary" aria-hidden="true" />
    <p>
      I built Kindred Kids with care for my mother, Georgina. I’ve managed to keep it free for providers for now. If it’s useful to you and you’d like to buy me a coffee, you can{" "}
      <a
        href={VENMO_URL}
        target="_blank"
        rel="noreferrer"
        className="font-medium text-primary underline underline-offset-2 hover:text-primary/80"
      >
        find me on Venmo
      </a>
      .
    </p>
  </div>
);

export default SupportBlurb;

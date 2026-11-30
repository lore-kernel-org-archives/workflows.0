Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053181;
	b=sl4RlKOhlfhpWXOJTqj1pXrQATkEA2KiNHUXpZ2MWT+cw9K6KUi5cT7JItpp4Rctyp5l
	 59g1lAxWrWb857xAblzS8wHMLaf/DIdvjMDi/iNFkYx8nd7sgXJI0kLjHZ8SFxM7PIHqf
	 r1YRfpOMLqe6ETJUaWLXOwfDctSVUyn0T7L0R5AaOSH9QNbRxsfAWCnv1Lkoayb7r95Mb
	 0he923cyI8BDtoNfWizP+U5qmOlrYlrJ4mALT0qTxHrs42QuIs3TCMmRuzuigoivkcz2U
	 rhffPf6OqT06Lr8LfDlqJNR6AVKA465YZC41Niiekd0gBfWEleEZKDr5nrGtltkbUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053181;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XwXdvxDvCv63AH3f5QG+f1nbYqXatamYWMcxrldcgz4=;
	b=1nN0s/iL3G2bidmqytcgn/DZeSf7a5e6syUagPKjICKQzXwQcseiI9YLr6UpHtjbSOzT
	 3gx5Lml/b7zcXQIOeAgy3fBA2qaLwzsjfRZ9yiHMPrUSf4u3X2o5HPAUc8ARdKiZRf778
	 lkYWiY5VlpiUXAVMQLwFkBspVZwtX72tq+kI8rX9Kz54Z+nmY8dcetxiqux1+qo8WlZT/
	 brUkBe5dmI7pNkQW1asT1bCFhqjPVApv2zVqBOMf33Tu/6FWCd4hWiUlL3mUdgQvfrhGQ
	 xKDPhyIsqX6aSFvoH7IZxhP3+Gn96OskoVdVXVtkHUQwgS9qeu7veZZpyBNKaGlvq8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYe8Akhh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF1B606A320;
	Mon, 30 Nov 2026 15:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYe8Akhh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F108B1F00896;
	Mon, 30 Nov 2026 15:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053180;
	bh=XwXdvxDvCv63AH3f5QG+f1nbYqXatamYWMcxrldcgz4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GYe8AkhhBaT9jnZM2UK0+pwVWx0uxq/8ytGpjv8AMQcbF4SaLe2qf3k+d26M22YIp
	 VLm9hxtnOSWdHWuU66sMRfwtr9KvPsvQ4Y5IYtGxlICh9aYyAMKAqO4OHlLCHtBmS4
	 LpF4AigPyTK75TfHzpcheaUpVa3mUOzEImGjifOIx3Bc9bPtYwSL/yJuSa4TEUpRZY
	 nbSPT9wBohXZ9YUhLsXZhAGCqcnhEpY/C2jctbeNJIRjf1ERLenNSeYEG4uvJfX6ZQ
	 F2PCLPW3yZSvvkKt84SV8hkr7rhxPIPCS4EFp7+HW2lUJv1AFXZLqA/iED6D1KeVKm
	 oAkrOTrEfUcYg==
Date: Mon, 30 Nov 2026 15:39:32 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Jonathan Corbet <corbet@lwn.net>, Linus Torvalds <torvalds@linux-foundation.org>, 
	Willy Tarreau <w@1wt.eu>, Leon Romanovsky <leon@kernel.org>, 
	Mark Brown <broonie@kernel.org>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Marc Zyngier <maz@kernel.org>, Eric Dumazet <edumazet@google.com>, 
	Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
	Jonathan Cameron <jic23@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Theodore Ts'o <tytso@mit.edu>, 
	David Hildenbrand <david@kernel.org>, Security Officers <security@kernel.org>, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <aw2YWSHyK_BUMTv5@gremlin>
References: <20261126171926.2766137-1-sashal@kernel.org>
 <20261126171926.2766137-2-sashal@kernel.org>
 <cf3596c6-742e-49c1-a90b-941d300d0b4a@kernel.org>
 <20261127014955.GBawjhw2j2YEUeiG1G@fat_crate.local>
 <awjopqoCJqwChwnF@laps>
 <awlCy3vDs0fKx1ku@gremlin>
 <df266692-7078-4313-8d03-6d0863077147@kernel.org>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <df266692-7078-4313-8d03-6d0863077147@kernel.org>

On Sun, Nov 29, 2026 at 09:05:24AM +0100, Krzysztof Kozlowski wrote:
> On 27/11/2026 10:18, Lorenzo Stoakes (ARM) wrote:
> > +cc Laurent who is probably interested in this and AI policy stuff in general.
> >
> > On Thu, Nov 26, 2026 at 09:19:18PM -0500, Sasha Levin wrote:
> >> 2. I'd argue that LLMs these days have the capability to write better
> >> changelogs and most of our human authors. We just need to be better about
> >> laying out our expectations of them.
> >
> > Strongly disagree with this, it doesn't match what I see in practice at all.
> >
> > I'd say that >50% of my review work is of AI-generated patches now, and the
> > commit messages and comments are consistently appalling + seriously painful to
> > deal with.
> >
> > It feels like something they are fundamentally bad at.
>
> Yep, the commit msgs only look good on the first glimpse, pretend to be
> good, long text, some code snippets, explanations referring to code
> logic, but when you read them and actually try to understand what
> message is saying, then they just suck.

Yeah, but if we can make it less text to read, we save reviewer's time
significantly.

To me that's the whole point of this.

--
Cheers, Lorenzo

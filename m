Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682324;
	b=KDx/EkxQaxv497AYtDL64yvEq4ZzxesjRkBqmCkobgy1UW1t1D0Vgsarmt1vl7qCkKeP
	 dE1uOQGfbf9jCjm83YCAOW6sV0WoH7dyx/4RM3WENtDwQByie/lRReRmcdCtgcXz1CW6k
	 1rva696JbLvLzJ5lqFiH+dgCrUq9cq/ABJ3IQsINrCTDvUJFoiRsYHiEQyq6UR/vwzrgn
	 oRw3sZ1l4UR2OWPb3w+rSPJyAUbuec6xFdIw1pjFawhu/inrtS2mjWVRKYVx0O2kiimU3
	 eaHbkx+3QCdEELjwn9HQDbmSGGWa1qs9MzlxbiNMSo9Q/nI+HnSJ4adRy8f20KsgcwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682324;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5xvxJyQHSw7R+No6iserR3sV0EbHi0j9lBCqiE1pJlI=;
	b=a0hANK7eC0ethyrnepuhOKv5yI+akgM0aI09I7fgAP3FpPsau2JUnU0uZvKXU9bJlrih
	 XXdAufniBIsBjrlZHJVc+ZbZU28Jvez5v99L6SttetlPSQ6aQ8f2uZuNwZk9RAgR7b/F+
	 Itk6otQqAOvOEwmLrKoyqCZyNSkTPsr9DkJWty1oQQe0QlPe+k2zhK10h2fpbFUJ49xkK
	 hL3MCDuZw3aw2H+nrI2tCpFWMrthBUekObuNCrAxXWqy5cWJzyYYsSZ+7BGpit0AOAqJn
	 8ky2NBgotFBAMFIBL0sKG4cOPYWVx95wP0K3XF/c53c2WERzyUuq78A1SS3G8PT3LXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="nswft/IN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CFC606A32F;
	Sat, 19 Dec 2026 12:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nswft/IN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65F071F000D9;
	Sat, 19 Dec 2026 12:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797682324;
	bh=5xvxJyQHSw7R+No6iserR3sV0EbHi0j9lBCqiE1pJlI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nswft/IN128zTTArZFlreg5w4TGIoCsol7tMmkKuEZF47DqJYa9j6hPcnhGpeZcy9
	 hRTTQ0zk6pmbe4mtmAnDC69V9S8Flj4lmtzvc3hn340b1nhbv5/1m1NpnsERpAjFuc
	 FZ0KbqiPlRgnciMGTb+Z2nh1yYMeLQTuJbFmELoI=
Date: Sat, 19 Dec 2026 13:11:48 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Johan Hovold <johan@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, security@kernel.org,
	Willy Tarreau <w@1wt.eu>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	workflows@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] docs: security-bugs: add key points section
Message-ID: <2026121938-oval-estimator-6f66@gregkh>
References: <20261219120622.3432828-1-johan@kernel.org>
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
In-Reply-To: <20261219120622.3432828-1-johan@kernel.org>

On Sat, Dec 19, 2026 at 01:06:20PM +0100, Johan Hovold wrote:
> Add an introductory key points (tl;dr) section to highlight some
> important but commonly overlooked instructions when reporting
> potential security issues.
> 
> Johan
> 
> 
> Changes in v2:
>  - clarify that findings should always be verified against mainline
>    (new)
>  - clarify what "mainline" is in parentheses
>  - use "git-am format" instead of "properly formatted" (patches)
>  - use "when sending" instead of "with" (LLM-assisted reports)

Thanks for doing this:

Reviewed-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

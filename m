Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364882;
	b=XJ0wq+dDvJtMfQNjNYnjQ28GFHATHFgNXVIptsqaA2Yb7M6KUpLiM9MgskNEpjEAwA1a
	 v300OPXKRA5BtWiuxEYHgE5dgcYAEkEsGwbgvBkG+f2N5bVU34gjl1uDS2IvrgUX4z0HD
	 GpAfTPl4lkuJoJdZ4gAF8FJdXugWhPbl+r0rhfJumgyxn1uH3h9OJjPJZQpxE4i1418lU
	 K7pt5JTxFl7JSE3qIJZPodCEF5ITO5QtSX7zYcfSSibq/ZJX/8/7LKwrJrONy1dIFkCX6
	 naO+evDs/0DJvvhieAmT3St0OBpMen3uhH0m4Lc3pXFmGn+umX+ohLprfingt+zlFag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364882;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=xnP5VIkTu7O3w5lXWFLmizu26iVkmjumQxgnjzZSpyg=;
	b=PAgDQFo8/4/lO/kMCA+Qa9EBFZ8r4az6Msbt4wPT3sV8D0nY09Di4rWP+MJGrcyKc2yg
	 k+J6BHmnH4FfORbJEW9WKHGjvDhWfcs7QAfERXQp4Eomt252JhOmkBm30DHDPqeEY+u/r
	 ybA9M7tDv1jtVEzH/wqJWVDpYifsJ+MjHjJ+ZOAnckgcJ9Emhtq5w7AoT/wT91+rBK0A/
	 Vv21YEBYppru69Mmgt3J8QIMHVq5lZJNhdMarA+UDjjOXY7cUmbbclBaFXUoakoWD3pun
	 TNYy4Zq3k/RkDOhXKff0arqSMHJqpAL/a0zYOrwIB/lB4LEqPLvfMOqMIFxBCtzu+qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=k3RWg8E7;
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21D7606A31D;
	Tue, 15 Dec 2026 20:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C21D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=k3RWg8E7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1797364872; bh=xnP5VIkTu7O3w5lXWFLmizu26iVkmjumQxgnjzZSpyg=;
	h=From:Message-ID:From;
	b=k3RWg8E7qtMbfiDRqWDPEyN+W46vFN1Vgq+6TQc4vMgwZX/erTaH2+IaqI7nOLTh+
	 qSh0DQNqF7rfoQKBL80yR8tuL3qhOEsJkr0GZz3l2zBdlut4mpo2MXiKxvjbQ+NOWa
	 jS2GI6yOkFRjEpPyW1paYolgeH7qSkcfBXPKW/dU=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id 78FA9C0484;
	Tue, 15 Dec 2026 21:01:12 +0100 (CET)
Date: Tue, 15 Dec 2026 21:01:11 +0100
From: Willy Tarreau <w@1wt.eu>
To: Johan Hovold <johan@kernel.org>
Cc: Security Officers <security@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, workflows@vger.kernel.org,
        linux-doc@vger.kernel.org
Subject: Re: [PATCH 0/6] docs: security-bugs: fixes and cleanups
Message-ID: <ayGch7u0iAVmlkZc@1wt.eu>
References: <20261207100222.1740894-1-johan@kernel.org>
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
In-Reply-To: <20261207100222.1740894-1-johan@kernel.org>

On Mon, Dec 07, 2026 at 11:02:16AM +0100, Johan Hovold wrote:
> Here are some language fixes and cleanups for security-bugs.rst and
> threat-model.rst.

Thank you for these nice cleanups, Johan. For the whole series:

Reviewed-by: Willy Tarreau <w@1wt.eu>

Willy
